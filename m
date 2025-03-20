From: "britter" <britter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle: add toolchain paths to gradle.properties
Date: Thu, 20 Mar 2025 20:28:47 +0000
Message-ID: <366929.r2704032115@nixpkgs.nixlore.dev>
In-Reply-To: <366929@nixpkgs.nixlore.dev>
References: <366929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366929#pullrequestreview-2704032115
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Great stuff! I think we don't need to go throw the properties file and could instead pass the toolchains directly as a system property using `-Dorg.gradle.java.installations.paths=...`, but that could also be a follow up PR.

I like that you went the extra mile ensuring that this works by reconfiguring the tests. This made me aware that we don't have any coverage testing, that toolchains actually work. I will look into this tomorrow.

Reviewed-by: britter <britter@users.noreply.github.com>

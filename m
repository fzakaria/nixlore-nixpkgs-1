From: "addict3d" <addict3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle: add toolchain paths to gradle.properties
Date: Thu, 20 Mar 2025 20:33:35 +0000
Message-ID: <366929.c2741599082@nixpkgs.nixlore.dev>
In-Reply-To: <366929@nixpkgs.nixlore.dev>
References: <366929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366929#issuecomment-2741599082
X-GitHub-Login: addict3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Great stuff! I think we don't need to go throw the properties file and could instead pass the toolchains directly as a system property using `-Dorg.gradle.java.installations.paths=...`, but that could also be a follow up PR.
> 
> I like that you went the extra mile ensuring that this works by reconfiguring the tests. This made me aware that we don't have any coverage testing, that toolchains actually work. I will look into this tomorrow.

Hrmm. Dropping the properties file will break usage from IntelliJ, as noted in https://github.com/NixOS/nixpkgs/issues/207153

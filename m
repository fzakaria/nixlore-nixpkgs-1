From: "britter" <britter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle: add toolchain paths to gradle.properties
Date: Fri, 04 Apr 2025 08:50:04 +0000
Message-ID: <366929.c2777979972@nixpkgs.nixlore.dev>
In-Reply-To: <366929@nixpkgs.nixlore.dev>
References: <366929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366929#issuecomment-2777979972
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @addict3d I've changed the test to be more lenient to changes in how we set up toolchains: https://github.com/NixOS/nixpkgs/pull/395965 once that is merged the test should be passing even with your changes. I'll let you know once it is merged.

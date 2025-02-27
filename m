From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongodb-atlas-cli: merge previous init pr
Date: Thu, 27 Feb 2025 21:05:31 +0000
Message-ID: <385465.c2689110382@nixpkgs.nixlore.dev>
In-Reply-To: <385465@nixpkgs.nixlore.dev>
References: <385465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385465#issuecomment-2689110382
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It looks like the source code is available upstream. We strongly prefer to build packages from source in Nixpkgs for auditability/reproducability/hermeticism reasons. Is there a reason to avoid building this package from source?

I saw that related tools are packaged on nix the same way (mongodb-ce and monogdb-compass), so I just followed the example. 

But agree, better from source. Updated!

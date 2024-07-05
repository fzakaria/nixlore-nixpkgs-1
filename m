From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libimagequant: 4.3.0 -> 4.3.1
Date: Fri, 05 Jul 2024 21:41:03 +0000
Message-ID: <312305.c2211442851@nixpkgs.nixlore.dev>
In-Reply-To: <312305@nixpkgs.nixlore.dev>
References: <312305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312305#issuecomment-2211442851
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it was a bug in `staging` due to erroneous `versionCheck` check, 4af3b807fccfddfceb4aad422018a5f9e8cdb8a0 fixed it. At least the test does not fail for me against `staging` locally.

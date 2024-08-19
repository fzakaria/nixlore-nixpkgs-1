From: "damhiya" <damhiya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coqPackages.MenhirLib: init at 20240715
Date: Mon, 19 Aug 2024 19:10:54 +0000
Message-ID: <334922.c2297258300@nixpkgs.nixlore.dev>
In-Reply-To: <334922@nixpkgs.nixlore.dev>
References: <334922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334922#issuecomment-2297258300
X-GitHub-Login: damhiya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested following versions of compcert (CompCert does not support coq 8.20 yet)
* coqPackages_8_19.compcert (compcert 3.14, MenhirLib 20240715)
* coqPackages_8_12.compcert (compcert 3.9, MenhirLib 20240715)
* coqPackages_8_11.compcert (compcert 3.8, MenhirLib 20200624)
* coqPackages_8_8.compcert (compcert 3.8, MenhirLib 20200624)

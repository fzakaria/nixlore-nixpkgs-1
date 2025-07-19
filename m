From: "wjjunyor" <wjjunyor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/onlyoffice: Fails to Activate Only Office
Date: Sat, 19 Jul 2025 13:54:43 +0000
Message-ID: <384842.c3092364046@nixpkgs.nixlore.dev>
In-Reply-To: <384842@nixpkgs.nixlore.dev>
References: <384842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384842#issuecomment-3092364046
X-GitHub-Login: wjjunyor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 
> What fix did you apply locally?

[Fix](https://github.com/WCBRpar/nixpkgs/commit/edb0191cb7de57b7272e13212faeb15ec6370c8d)

--- OnlyOffice module sets headers concurrently - just fixed add_header with more_set_headers:

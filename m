From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: Iso images (because of squashfs)
Date: Mon, 31 Mar 2025 08:41:45 +0000
Message-ID: <390696.c2765535286@nixpkgs.nixlore.dev>
In-Reply-To: <390696@nixpkgs.nixlore.dev>
References: <390696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390696#issuecomment-2765535286
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 
> However, according to the explanations given by [@Mic92](https://github.com/Mic92) at [bc4927a](https://github.com/NixOS/nixpkgs/commit/bc4927a5263aef5f418e81dc97c23bbf57f23d81), we cannot set it lower as it would break all python packages and according to the comment that was present at that time, we cannot set it to 0 either and 1 would still cause the issue.
> 
> [@Mic92](https://github.com/Mic92) do you know if all that still stands or did anything changed ?

This is a limitation of the zip file format, which is very unlikely to change.

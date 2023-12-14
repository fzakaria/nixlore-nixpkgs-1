From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] bazel_7: init at 7.0.0
Date: Thu, 14 Dec 2023 19:28:29 +0000
Message-ID: <262152.c1856454027@nixpkgs.nixlore.dev>
In-Reply-To: <262152@nixpkgs.nixlore.dev>
References: <262152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262152#issuecomment-1856454027
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oddly enough no, but I observed it a few times. I think it boils down to getting the right Java version to compile Bazel, with the right Java language version flags. But I am not sure.

Le 14 décembre 2023 16:11:16 GMT+01:00, Hoang Nguyen ***@***.***> a écrit :
>Does this `bazel_7` package also suffers from https://github.com/NixOS/nixpkgs/issues/273500? I've not tested it yet. Just wondering.
>
>-- 
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/pull/262152#issuecomment-1856028534
>You are receiving this because you were assigned.
>
>Message ID: ***@***.***>

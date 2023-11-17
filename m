From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autoPatchelfHook: fix --extra-args parsing
Date: Fri, 17 Nov 2023 16:10:40 +0000
Message-ID: <268034.c1816701374@nixpkgs.nixlore.dev>
In-Reply-To: <268034@nixpkgs.nixlore.dev>
References: <268034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268034#issuecomment-1816701374
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Then would you mind adding a note about the behavior of that flag in the flag documentation ? About the fact that it swallows everything and must therefore be used last ?

Le 17 novembre 2023 15:34:47 GMT+01:00, K900 ***@***.***> a écrit :
>@K900 commented on this pull request.
>
>
>
>> @@ -336,7 +336,7 @@ def main() -> None:
>     )
>     parser.add_argument(
>         "--extra-args",
>-        nargs="*",
>+        nargs="...",
>
>It's harder to escape the arguments properly in the bash wrapper if doing things that way. Right now it's just a bash array that gets expanded cleanly.
>
>-- 
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/pull/268034#discussion_r1397409502
>You are receiving this because your review was requested.
>
>Message ID: ***@***.***>

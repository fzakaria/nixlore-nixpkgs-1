From: "paperdigits" <paperdigits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darktable: 4.8.1 -> 5.0.0
Date: Sun, 22 Dec 2024 18:22:05 +0000
Message-ID: <367238.c2558546420@nixpkgs.nixlore.dev>
In-Reply-To: <367238@nixpkgs.nixlore.dev>
References: <367238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367238#issuecomment-2558546420
X-GitHub-Login: paperdigits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The database schema gets updated each version and is generally backward incompatible. The project does not test backward compatibility.

You can argue with the general approach all you want, but its been like this for a long time. If you'd like to do the dev work and testing needed to change the behavior that'd be great.

On December 22, 2024 10:01:40 AM PST, "Gaétan Lepage" ***@***.***> wrote:
>> This should not be concerning, this is the case on every major version upgrade.
>
>I don't know darktable very well, but I would argue with this general approach.
>
>-- 
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/pull/367238#issuecomment-2558539452
>You are receiving this because you were mentioned.
>
>Message ID: ***@***.***>

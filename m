From: "paperdigits" <paperdigits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darktable: 4.8.1 -> 5.0.0
Date: Sun, 22 Dec 2024 16:26:01 +0000
Message-ID: <367238.c2558509745@nixpkgs.nixlore.dev>
In-Reply-To: <367238@nixpkgs.nixlore.dev>
References: <367238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367238#issuecomment-2558509745
X-GitHub-Login: paperdigits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should not be concerning, this is the case on every major version upgrade. 

Make a backup of your sqlite dbs before upgrade.

On December 22, 2024 5:59:27 AM PST, Lucas Eduardo ***@***.***> wrote:
>> When updating from the stable 4.8 series, please bear in mind that your edits will be preserved during this process, but the new library and configuration will no longer be usable with 4.8.
>>
>> You are strongly advised to take a backup first.
>
>
>This may be concerning. What about 5.x be darktable_5 for some time?
>
>-- 
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/pull/367238#issuecomment-2558465932
>You are receiving this because you were mentioned.
>
>Message ID: ***@***.***>

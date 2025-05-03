From: "paperdigits" <paperdigits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darktable: Incomplete photo export in darktable-cli without OpenCL
Date: Sat, 03 May 2025 19:15:49 +0000
Message-ID: <403954.c2848766836@nixpkgs.nixlore.dev>
In-Reply-To: <403954@nixpkgs.nixlore.dev>
References: <403954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403954#issuecomment-2848766836
X-GitHub-Login: paperdigits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. This seems like one that's going to be tricky. 🙃

On May 3, 2025 11:42:04 AM PDT, mayjs ***@***.***> wrote:
>mayjs left a comment (NixOS/nixpkgs#403954)
>
>> Hi, thanks for the report. Can you try exporting with hq mode enabled as noted in <[darktable-org/darktable#18127 (comment)](https://github.com/darktable-org/darktable/issues/18127#issuecomment-2848731584)>
>>
>> `--hq true`
>>
>> Thanks!
>> […](#)
>
>Actually, I already ran the test suite as a part of my experiments, the results also show the issue.
>So HQ mode does not seem to make a difference (I even set it to false for one of my tests).
>
>Let me know if I can assist in any other way! I would love to help resolve this, I just don't know the best approach for further analysis right now.
>
>--
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/issues/403954#issuecomment-2848753648
>You are receiving this because you were mentioned.
>
>Message ID: ***@***.***>

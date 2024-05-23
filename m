From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bug on floorp browser (workspaces and keyboard shortcuts)
Date: Thu, 23 May 2024 18:27:30 +0000
Message-ID: <312383.c2127790264@nixpkgs.nixlore.dev>
In-Reply-To: <312383@nixpkgs.nixlore.dev>
References: <312383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312383#issuecomment-2127790264
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Floorp is now open-source again. The `Floorp-private-components` repository is now public.

Never said anything opposite. Actually, I was the one that raised the issue there.

> Which means Floorp is not proprietary software anymore.
> Floorp Shared Source License (Based on the Microsoft Shared Source CLI, C#, and JScript License)

Open source != Proprietary. Something can be open-source (or more often in such cases, open-core), but still be unfree software.

But they seem to have changed their license, that is right.

As for the Microsoft Shared Source license - there are several variants of them, some which have been apparently classified as free by OSI. But they do specify which one, so we cannot be sure. And trusting that company with goodwill w.r.t open-source is a whole other matter furthermore.

From their current (23-05-2024) [README](https://github.com/Floorp-Projects/Floorp-private-components/blob/main/README.md):

> Use of Private Components Irrespective of License (Applicable Only for Commercial Use)
>
>    You are allowed to use private components without being bound by the license terms, provided these private components are not distributed to others.
>
> The application of this repository's license depends on whether or not you redistribute the software in any form.
>
> If you do not redistribute the software, the license does not apply, granting you the freedom to use the software or source code as desired. Conversely, any redistribution of the software, regardless of its form, must comply with the specified license terms.
>
>    As an exception, groups, organizations, and individuals authorized by Floorp or Ablaze have permission to use the source code in this repository beyond the constraints of the license, as permitted.
>
>    The Mozilla Foundation and Mozilla Corporation are also permitted to use the source code from this repository under the MPL 2.0 License.

While this cannot be really classified as commercial use - this does not bring me particular confidence that we really are allowed to redistribute these components. As long as we do not have **written** permission from them (such as the last paragraph w.r.t Mozilla), I'm not willing to risk anything. And after all, IANAL - so I'm not really in position to provide 100% clearance on that matter too.

I have already had to deal enough with all these licensing shenigangs and pretty fed up at this point, if I'm honest. Because, who knows really, that they don't change the license again in a month or so.

In the end, my comment from above and esp. #311924 still stands. I'm - personally - still not willing to support/maintain (potentially) unfree software in **any** capacity.

But if you do, we can work something out I guess - I'm also available on [Matrix](https://matrix.to/#/@c8h4:c8h4.io).

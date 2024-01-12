From: "ManuelSchneid3r" <ManuelSchneid3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: albert launcher license/distribution issues
Date: Fri, 12 Jan 2024 23:28:42 +0000
Message-ID: <279226.c1890140716@nixpkgs.nixlore.dev>
In-Reply-To: <279226@nixpkgs.nixlore.dev>
References: <279226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279226#issuecomment-1890140716
X-GitHub-Login: ManuelSchneid3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @eli-schwartz You spread this all over the web. I see that your personal preference is copyleft, however spreading bad press just because you dont like the licencse is not fair and plain immoral imho.
> 
> You are factually wrong about my thought processes and personal feelings.
> 
> I respect the right of software developers to license or relicense their personal work as they wish -- I have zero respect for software developers who commit copyright infringement against third-party contributions by claiming they are legally permitted to relicense copyleft software that they don't own.

Thats fine. I dont. 

> You do need to verify what was contributed and that no traces remain. You also need to reassure potential users that this has been done.

Because this is so exhausting to discuss over and over I indeed took the time to review it. [Core and plugins](https://github.com/albertlauncher/albert/issues/1354) are done, [python plugins](https://github.com/albertlauncher/albert/issues/1349) are on the way.

> No one believes a word out of the mouth of someone that proudly proclaims "I don't understand copyright, so I'm going to write my own license to protect my rights that the GPL already gives me", and then deletes the discussion when users raise their concerns. Deleting the issue sends a very loud and clear message to users, and it's not a polite message.

Because I was (am) not willing to release the code under a copyleft license, people became so upset that the discussion completely escalated and became personal. I only deleted the issue because they completely threw me off balance with demands, insults, and ingratitude, and it was such a low-level discussion that didn't belong on an issue tracker. Moreover, it eventually turned into a general flamewar and had nothing to do with the licensing of Albert in the end. 

> If you want to know whether the code contains someone else's legally significant GPL contribution, you need to perform a proper review.

There have never been GPL contributions besides a few Python plugins. There license transition to MIT is waiting to be approved, if rejected they will be removed.

> The GPl explicitly forbids "combined works" containing code incompatible with the GPL. Combining a GPL licensed plugin with a program that is not GPL compatible (such as a proprietary freeware license) is a combined work. The general rule of thumb is that use of "APIs" or "linking" means it's a combined work. The standard workaround for this is to communicate with software under an incompatible license by invoking the incompatible software as an externally forked disk executable, and only using the standard output stream (which is content that the software produces; much like using Microsoft Word to write a school essay doesn't mean that your school essay belongs to Microsoft).
> 
> Note that it also depends what sort of information is actually being communicated via rpc: https://www.gnu.org/licenses/gpl-faq.en.html#MereAggregation
> 
> Keep in mind that the GPL was written by "actual for real lawyers" with the explicit intent of treating plugins as a technology which authors of nonfree software often try to use to "nefariously circumvent their obligations when incorporating GPL code into their program.
> 
> In short: albert plugins that use the GPL (whether the plugin code is GPL or whether it links to a GPL library) are illegal to distribute in binary form, even in a separate package.
> 
> I would like to think that they're illegal to distribute in source form as well, but I'm not sure that's actually legally the case... it's an unethical attempt to violate the spirit of the law anyway, so, boo.

> Note that the LGPL exists explicitly for the case where authors of software would like to write GPL software but also wish to allow proprietary software to use the GPL stuff. The LGPL solves this use case by permitting linking an LGPL shared library with proprietary (and other non-GPL) software, as long as the user has the right to modify, redistribute, etc. the shared library (and use the proprietary program in combination with the updated version of the shared library).
> 
> The authors of the LGPL explicitly note that it is only intended to be used in cases where the Free Software Movement's goals of promulgating Free Software are better served by providing Free Software alternatives to proprietary libraries. e.g. media codecs designed to compete with proprietary alternatives, where wide community adoption is key, even when that means convincing proprietary software to adopt an LGPL dependency.

Thats right. I think i understand the GPL, although I dont see the point in that "IO is not combined work thing". Thats just a technical aspect. They are functionally equivalent. Sure serialization adds overhead but its possible to emulate using RPCs.

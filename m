From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: mention nixf-tidy in contributing guide
Date: Sat, 10 Aug 2024 16:39:17 +0000
Message-ID: <332695.c2282204401@nixpkgs.nixlore.dev>
In-Reply-To: <332695@nixpkgs.nixlore.dev>
References: <332695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332695#issuecomment-2282204401
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This either needs to get a better CLI frontend
>
> I think @Aleksanaa is working on this :)

I agree with @flokli that we need a local CLI frontend (and some docs on how to run it). I'd rather not leave this in limbo, so unless we know this will be completed in the near future (like within a week or so, is this doable?), I'd be in favor of disabling the workflow until then. Note that it's very easy to disable/reenable workflows in the UI: ![2024-08-10_18-26](https://github.com/user-attachments/assets/61ea00ba-4255-4f4e-9dc3-d001170f3809)

I merged [the original addition](https://github.com/NixOS/nixpkgs/pull/330066) of the workflow fairly quickly and as experimental, so we should also not hesitate to acknowledge some flaws, work them out first, and then try again :)

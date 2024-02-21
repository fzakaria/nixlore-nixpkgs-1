From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: CONFIG_NET_SCH_FQ_CODEL=y
Date: Wed, 21 Feb 2024 20:46:47 +0000
Message-ID: <290483.c1957882312@nixpkgs.nixlore.dev>
In-Reply-To: <290483@nixpkgs.nixlore.dev>
References: <290483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290483#issuecomment-1957882312
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Could you set up a QEMU test with HDD (with precise values for emulating HDD, e.g. slow seek times, 7200RPM thingies) before this PR / after this PR?
> 
> No.

Then I'm afraid we will have trouble to proceed here because there are very few details on why this is any relevant and this introduces a weird precedent where everyone with their usecase could say "I think this will make things faster so let's do X".

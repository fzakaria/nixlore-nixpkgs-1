From: "jasonkwh" <jasonkwh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Microphone not working on NixOS 24.11
Date: Thu, 19 Dec 2024 23:39:50 +0000
Message-ID: <365577.c2555961270@nixpkgs.nixlore.dev>
In-Reply-To: <365577@nixpkgs.nixlore.dev>
References: <365577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365577#issuecomment-2555961270
X-GitHub-Login: jasonkwh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Family 17h/19h HD Audio Controller  [alsa]
> 
> It's good to know that your audio device is still recognized just not the source.
> 
> Here's the changelog for the 6.6.64 kernel: https://cdn.kernel.org/pub/linux/kernel/v6.x/ChangeLog-6.6.64 I couldn't find anything that directly relates to the Family audio controller, but you might be able to.
> 
> At this point we should triage whether this can be reproduced on other GNU/Linux systems. I'd recommend creating a bootable USB (recommend using ventoy for this task) with a live environment of a distribution that ships a graphical desktop with a recent kernel (Endeavor OS or Fedora Workstation come to mind). That way we can be sure it's a nixpkgs issue and not a wider hardware issue.
> 
> Also can you share your `configuration.nix` here. Even if you didn't change anything it would be helpful to have.

Hey mate. I did a test with OpenSUSE Tumbleweed live cd with Kernel 6.11.8, the mic is working:

![Screenshot_20241219_183605](https://github.com/user-attachments/assets/31b5cd9a-ca0d-4cf4-9ef8-b2e8bcd2ac50)

I believe is NixOS's issue now.

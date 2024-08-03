From: "SpiderUnderUrBed" <SpiderUnderUrBed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Multimonitor on wayland CRASHES (Nvidia/PRIME)
Date: Sat, 03 Aug 2024 01:58:08 +0000
Message-ID: <331013.c2266328341@nixpkgs.nixlore.dev>
In-Reply-To: <331013@nixpkgs.nixlore.dev>
References: <331013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331013#issuecomment-2266328341
X-GitHub-Login: SpiderUnderUrBed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out this is when i enabled PRIME sync, I enabled prime sync because it did not work beforehand but I have a few slew of issues like wayland doesn't work either way, plasma x11 does not work so I have to use gnome. This should still be treated as a bug for those reasons plus PRIME sync should not have these adverse effects, I may have showed a image of what happens when I try plasma x11 without sync in one of the linked references but ill re-iterate:
![image](https://github.com/user-attachments/assets/ddc0c0f3-1cd7-4cc2-b86b-0e0e81f7f907)


Also some of the other bugs I mentioned in the links are worth investigating. I will re-try prime offloading and other prime modifications and document this issue.

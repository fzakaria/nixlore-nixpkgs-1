From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox on darwin pulls in pipewire, causes eval error
Date: Thu, 30 Jan 2025 14:07:46 +0000
Message-ID: <366581.c2624615240@nixpkgs.nixlore.dev>
In-Reply-To: <366581@nixpkgs.nixlore.dev>
References: <366581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366581#issuecomment-2624615240
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI we had a discussion on the matter yesterday in Matrix and I stand corrected that it's indeed quite doable to wrap a darwin bundle without messing with bundle metadata etc., we just need to make some adjustments. I've posted https://github.com/NixOS/nixpkgs/pull/377863 as draft and will complete it some time. It's not ready yet (firefox is currently broken when any tab is opened), but it's a matter of bending the wrapping code a bit (probably some PATHs still set incorrectly pointing to wrong resources).

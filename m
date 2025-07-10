From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] floorp: disable LTO
Date: Thu, 10 Jul 2025 10:28:30 +0000
Message-ID: <422814.c3056820822@nixpkgs.nixlore.dev>
In-Reply-To: <422814@nixpkgs.nixlore.dev>
References: <422814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422814#issuecomment-3056820822
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to some comments in #418473, this seems to affect vanilla Firefox 128 ESR. So this shouldn't be a Floorp-specific change? 
(Getting a straight answer for that proved to be difficult, in any case ..)

What's the performance impact here? LTO on Firefox is not a trivial optimization, to say it lightly. 

I cannot reproduce this issue (AMD GPU + Sway), seems to affect mostly Nvidia installation anyway, which drivers aren't really integrated properly into Linux .. (and Hyprland, which devs simply don't care about)  

I test-built it, seems fine. But again, if it affects vanilla FF 128 ESR, then changing it only for Floorp is kind of wrong.

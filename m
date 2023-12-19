From: "techknowlogick" <techknowlogick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] openbb-terminal: init at 3.2.4
Date: Tue, 19 Dec 2023 05:50:03 +0000
Message-ID: <274139.c1862163140@nixpkgs.nixlore.dev>
In-Reply-To: <274139@nixpkgs.nixlore.dev>
References: <274139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274139#issuecomment-1862163140
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthiasbeyer hmm... that's interesting. Thanks for the additional testing. My thoughts are: as you're seeing the window, then the pywry dep is probably working, but as it is blank then possible the HTML inside of it is erroring out. And since pywry/wry is kinda like electron, there is probably a webdeveloper console I could capture errors in (or this assumption could be completely wrong, and pywry is missing some gtk lib)
Are you on NixOS, or using nixpkgs on another distro? I suspect what you are facing is something related to the pywry dependency, and so I'd like to try to replicate the environment you're using.

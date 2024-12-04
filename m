From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Step-CA systemd is using wrong user
Date: Wed, 04 Dec 2024 11:05:25 +0000
Message-ID: <359076.c2516994452@nixpkgs.nixlore.dev>
In-Reply-To: <359076@nixpkgs.nixlore.dev>
References: <359076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359076#issuecomment-2516994452
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cafrays 
Firstly this is a community project where almost all contributors participate in their free time. Secondly, the people you pinged are to my knowledge relatively inactive (including me) and the step-ca service is not that popular. Also this service has been working in the past and also should have a test in nixpkgs. Lastly it doesn't make any sense that the systemd unit does not match the hardcoded nixpkgs config. That seems to indicate to me that this is not a NixOS system or something else is broken at your side.

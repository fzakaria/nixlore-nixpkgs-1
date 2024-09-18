From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] release-unfree: init
Date: Wed, 18 Sep 2024 17:36:52 +0000
Message-ID: <342529.c2359051512@nixpkgs.nixlore.dev>
In-Reply-To: <342529@nixpkgs.nixlore.dev>
References: <342529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342529#issuecomment-2359051512
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking past the surface, isn't it useful to know that Aseprite is building correctly? And also getting insight on other software failing to build:

![image](https://github.com/user-attachments/assets/79f1199a-4f0d-4e68-9705-111a4f3790ef)

It goes without saying, please pay for Asperite if you're going to use it. There is also an argument to make that setting NIXPKGS_ALLOW_UNFREE=1 isn't exactly the same as accepting the EULA. Or you could say that packaging Asperite in the first place is discouraging people to buy the software as it reduces the friction of building from source vs the other binary distributions the project is providing.

The subject is quite deep and it would be nice to be able to have a richer conversation around it. I agree the current setup isn't ideal, but also, please understand that it isn't exactly easy to setup a whole parallel build infra for this exploration.

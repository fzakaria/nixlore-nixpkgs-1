From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] godot_4: add godot_4-mono
Date: Tue, 05 Nov 2024 12:44:42 +0000
Message-ID: <353242.c2457073836@nixpkgs.nixlore.dev>
In-Reply-To: <353242@nixpkgs.nixlore.dev>
References: <353242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353242#issuecomment-2457073836
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GameDungeon I don't see anything in there about profiling mono, and I'm not sure that having native debug info would even help with that.  It does sound like having debug info would be useful in general for profiling, but I think we should deal with that in another PR.  

Feel free to create an issue.  It would be especially useful if you can describe exactly how you want to go about profiling godot or something built with godot.

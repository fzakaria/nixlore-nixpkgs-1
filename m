From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmni: drop
Date: Sat, 03 May 2025 18:09:10 +0000
Message-ID: <403802.c2848741002@nixpkgs.nixlore.dev>
In-Reply-To: <403802@nixpkgs.nixlore.dev>
References: <403802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403802#issuecomment-2848741002
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > so it makes sense to call a client "done".
> 
> I would interpret "completed" as "no new features". So I would expect upstream to still make compatibility fixes, e.g. for newer gcc. Especially when they changed "not maintained" to "completed" recently.
> 
> Thus, I'm not sure whether the call to just drop based on "no maintenance" was correct here...

As far as I can tell no work has been done on it in over 2 years, it seems like at this point it's unlikely to be fixed and will continue to break with new GCC versions.

From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stalwart-mail: add module-local stateVersion option
Date: Sun, 23 Jun 2024 07:20:35 +0000
Message-ID: <321873.c2184759687@nixpkgs.nixlore.dev>
In-Reply-To: <321873@nixpkgs.nixlore.dev>
References: <321873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321873#issuecomment-2184759687
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After longer thinking about your response on my suggestion is agree with you that we should not add a local state version. 

The main problem on the old code on my opinion was, that is was a very bad UX in override to state logic and bootstrapping logic of the state dir (which is still a topic on my opinion when someone wants to move that), let's improve on that UX and try to avoid additional states. Choosing defaults based on the nixos State version is the right approach, and adding more state is possibly not the best idea I had :)



Let me think some days over how I would try to increase that UX without adding more state Version and not over complicating the modules logic

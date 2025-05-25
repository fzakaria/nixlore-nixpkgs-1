From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How do we deal with AI-generated issues?
Date: Sun, 25 May 2025 10:47:54 +0000
Message-ID: <410741.c2907750878@nixpkgs.nixlore.dev>
In-Reply-To: <410741@nixpkgs.nixlore.dev>
References: <410741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410741#issuecomment-2907750878
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is that even when asking to run `nix-info`, it isn't necessary for all issues type because some does not rely on system info at all (eg. request package update, module or even the blank issue).

Considering the number of issues has only kept growing (over 10k issue open now) it is possible that spam issue will get noticed for a while unless obvious enough to be closed directly. This can be especially bad if user can just ask to fill the system metadata with any of the thousand examples on other issues (or paste a pre-made text) 

We currently have nothing set to close automatically "inappropriate issues" when missing metadata because it would probably be considered as quite rude, and would probably hide some very needed interventions.

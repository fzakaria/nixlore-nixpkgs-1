From: "nessdoor" <nessdoor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/openafsServer: give users the possibility of specifying privileged administrators declaratively
Date: Wed, 13 Nov 2024 00:20:12 +0000
Message-ID: <336793.c2472000587@nixpkgs.nixlore.dev>
In-Reply-To: <336793@nixpkgs.nixlore.dev>
References: <336793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336793#issuecomment-2472000587
X-GitHub-Login: nessdoor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@spacefrogg sorry for taking so long to respond, I have been on a hiatus from NixOS contributions, but now I'm back.

I am sorry I cannot quite understand your comment, or get any suggestion on how to improve my PR from it. Did I do something wrong?
You talk about overriding `ExecStart` and `ExecStop` via `mkForce`, but this PR does not alter any of those fields, instead relying on `preStart` and `ExecPostStart` to carry out its job. Am I missing some source of incompatibility in so doing?

Could you link any relevant issues that could be related to your concern? I might find some time to spare and work on it.

If you do not find any reason to keep this PR from being merged, could you also approve it?

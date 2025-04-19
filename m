From: "Henry-Hiles" <Henry-Hiles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/livekit: init, nixos/lk-jwt-service: init
Date: Sat, 19 Apr 2025 03:28:31 +0000
Message-ID: <399627.c2816497062@nixpkgs.nixlore.dev>
In-Reply-To: <399627@nixpkgs.nixlore.dev>
References: <399627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399627#issuecomment-2816497062
X-GitHub-Login: Henry-Hiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Third pass, a bit smaller because we're slowly getting there.
> 
> What I would like next, as previously announced, is a NixOS test. I'm not sure about the scope, whether one for LiveKit itself makes sense or one for the Element Call stack would be more appropriate.
> 
> Now we most likely won't place calls on that test, but it should demonstrate the integration of these options with each other and provide some guarantees, that it keeps working.

Hi, I'd prefer not to bother writing a test, as I have no idea how to do so. Could either you write one or this could be merged and a test could be added later? Thanks.

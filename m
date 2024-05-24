From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Podman is broken on unstable
Date: Fri, 24 May 2024 10:49:04 +0000
Message-ID: <314108.c2129229815@nixpkgs.nixlore.dev>
In-Reply-To: <314108@nixpkgs.nixlore.dev>
References: <314108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/314108#issuecomment-2129229815
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just for reference mine is:

    virtualisation = {
      podman = {
        enable = true;
        dockerCompat = true;
      };
    };
  
The only thing I can think of is to try removing the `oci-containers.backend` line to see if that is what is causing the issue?

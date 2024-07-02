From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glfw: add missing substitutions in glfw3
Date: Tue, 02 Jul 2024 05:39:46 +0000
Message-ID: <323510.c2201977550@nixpkgs.nixlore.dev>
In-Reply-To: <323510@nixpkgs.nixlore.dev>
References: <323510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323510#issuecomment-2201977550
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I'm getting `Could not initialize GLEW.` in `vcv-rack`
cc @eclairevoyant 
```
❯ results/vcv-rack/bin/Rack
terminate called after throwing an instance of 'rack::Exception'
  what():  Could not initialize GLEW
Aborted (core dumped)
```

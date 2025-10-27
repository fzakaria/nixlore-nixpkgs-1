From: "alemonmk" <alemonmk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Warpgate: init at 0.17.0
Date: Mon, 27 Oct 2025 04:45:13 +0000
Message-ID: <409821.c3449497964@nixpkgs.nixlore.dev>
In-Reply-To: <409821@nixpkgs.nixlore.dev>
References: <409821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409821#issuecomment-3449497964
X-GitHub-Login: alemonmk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yuyuyureka looks like ofborg is [doing](https://logs.ofborg.org/?attempt_id=e6daee75-3fce-43b5-865a-162ab96e51f1&key=nixos%2Fnixpkgs.409821) [fine](https://logs.ofborg.org/?attempt_id=b9448090-af46-4c2b-ac58-aabb21703850&key=nixos%2Fnixpkgs.409821).

I've deleted `settings.http.enable` as its now always on; added a note in release note telling people to run `recover-access`, and be more consistent in syntax within tests node definition (yeah, nit-pick of my own).

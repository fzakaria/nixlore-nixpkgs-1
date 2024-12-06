From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linkding: init at 1.36.0
Date: Fri, 06 Dec 2024 16:32:46 +0000
Message-ID: <341963.c2523689904@nixpkgs.nixlore.dev>
In-Reply-To: <341963@nixpkgs.nixlore.dev>
References: <341963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341963#issuecomment-2523689904
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Converted to draft since this is actually *much* harder than I originally thought. This is a Django application built with Docker-only deployments in mind, and will require at least twice as much code to actually work as intended.

If someone is interested in taking over, please do!

Update: I'm going to try following the [Dockerfiles](https://github.com/sissbruecker/linkding/blob/c3149409b0495fe1723c5e7b714829268beb94a2/docker/) - hopefully that goes better than using the GitHub Actions workflow as reference.

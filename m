From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `services.gitlab-runner-clear-docker-cache` configures a broken service
Date: Wed, 17 Sep 2025 10:00:15 +0000
Message-ID: <420020.c3302247155@nixpkgs.nixlore.dev>
In-Reply-To: <420020@nixpkgs.nixlore.dev>
References: <420020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420020#issuecomment-3302247155
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if this service is sufficiently doing what it says on the tin even if `bash` is available, since I have a host that has been accumulating 100s of GB of docker images over months anyways.

From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue: add systemd slices for related services
Date: Wed, 02 Oct 2024 00:41:30 +0000
Message-ID: <279915.c2387337052@nixpkgs.nixlore.dev>
In-Reply-To: <279915@nixpkgs.nixlore.dev>
References: <279915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279915#issuecomment-2387337052
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That module has a few services
* `paperless-scheduler.service`
* `paperless-task-queue.service`
* `paperless-consumer.service`
* `paperless-web.service`

Afaict, these services are all parts which allow the larger Paperless system to function robustly.

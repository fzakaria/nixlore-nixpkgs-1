From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 400 error when immich client interacts with immich server.
Date: Sun, 06 Oct 2024 23:22:43 +0000
Message-ID: <346275.c2395627283@nixpkgs.nixlore.dev>
In-Reply-To: <346275@nixpkgs.nixlore.dev>
References: <346275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346275#issuecomment-2395627283
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Make sure to set proxyWebsockets = true in your nginx config.

Thanks that fixed the "Server offline" issue ! 

> FYI: You don't need a GPU to use Immich's machine learning features. It works just fine on my 7y/o 15W CPU alone.

Good to know, CPU requirements was one  of the worries. I will probably try once I got the basics working.

I've upgraded to [v1.117.0](https://github.com/immich-app/immich/releases/tag/v1.117.0) but still get the "id must be a UUID" error from CLI when trying to upload an image. I will take it up upstream.

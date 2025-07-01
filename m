From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-container-toolkit: reintroduce nvidia runtime wrappers
Date: Tue, 01 Jul 2025 17:51:58 +0000
Message-ID: <421088.c3024997568@nixpkgs.nixlore.dev>
In-Reply-To: <421088@nixpkgs.nixlore.dev>
References: <421088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421088#issuecomment-3024997568
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @ConnorBaker!

I don’t know if there is a way to do so. If there is, I am completely fine getting tagged with things like this. I have been maintaining the GPU support through CDI for some time now. 

This should not be as brittle as before, since Docker is doing some of the heavy lifting nowadays, even with the nvidia-container-cli. Things are not as brittle as they were with the docker-nvidia wrapper.

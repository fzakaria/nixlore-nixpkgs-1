From: "krauspe" <krauspe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Open-WebUI: ffmpeg issue
Date: Thu, 17 Apr 2025 16:24:00 +0000
Message-ID: <335985.c2813481592@nixpkgs.nixlore.dev>
In-Reply-To: <335985@nixpkgs.nixlore.dev>
References: <335985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335985#issuecomment-2813481592
X-GitHub-Login: krauspe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm running open-webui using the following command to do local installation (as recommendet in the docs for that case):

uvx --python 3.11 open-webui@latest serve

I can't figure out how to pip install ffmpeg-downloader (or any other package) in the venv which has been secretly build somewhere "hidden" in the filesystem.
(even after numerous google searches)

Any help would be great.

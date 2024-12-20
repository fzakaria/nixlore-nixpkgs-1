From: "kugland" <kugland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Subtitle Composer fails to build
Date: Fri, 20 Dec 2024 18:04:00 +0000
Message-ID: <358765.c2557480018@nixpkgs.nixlore.dev>
In-Reply-To: <358765@nixpkgs.nixlore.dev>
References: <358765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358765#issuecomment-2557480018
X-GitHub-Login: kugland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just created a pull request that changes the dependency from `ffmpeg` to `ffmpeg_6`, and it now builds and works.

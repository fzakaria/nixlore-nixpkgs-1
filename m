From: "kugland" <kugland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Subtitle Composer fails to build
Date: Sun, 08 Dec 2024 07:58:01 +0000
Message-ID: <358765.c2525497103@nixpkgs.nixlore.dev>
In-Reply-To: <358765@nixpkgs.nixlore.dev>
References: <358765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358765#issuecomment-2525497103
X-GitHub-Login: kugland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those seem to be issues related to some change in ffmpeg’s API. There are already commits upstream, but they have not been released into an stable version. Any idea of what should I do? Should I use an unstable version with those commits applied? Or apply those specific commits on the code of version 0.8.1?

https://invent.kde.org/multimedia/subtitlecomposer/-/commits/master?ref_type=heads

![image](https://github.com/user-attachments/assets/a053b3e9-3635-4b6f-b46b-c14986b518d4)

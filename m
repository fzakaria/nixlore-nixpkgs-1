From: "urbas" <urbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weasis: add 3D rendering support
Date: Tue, 15 Apr 2025 06:07:22 +0000
Message-ID: <398482.c2803916108@nixpkgs.nixlore.dev>
In-Reply-To: <398482@nixpkgs.nixlore.dev>
References: <398482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398482#issuecomment-2803916108
X-GitHub-Login: urbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Awesome! Thanks for fixing it, @axelkar! I was able to build and run it. I verified that 3D rendering now works (see screenshot below).

![image](https://github.com/user-attachments/assets/553afe4d-39e1-4f9d-b4ca-026775af5074)

The changes look great to me and it's also a nice cleanup moving the whole thing into `opt/share`.

Just one comment: the `bin` directory previously contained two executables: `Weasis` and `Dicomizer`. You mind wrapping the other executable as well? I would recommend doing a for-loop over all executables.

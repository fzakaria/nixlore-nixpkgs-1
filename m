From: "hackrdotsh" <hackrdotsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: code-cursor: missing entries to install `cursor` and `code` commands on NixOS
Date: Sun, 27 Apr 2025 19:30:03 +0000
Message-ID: <402342.c2833606279@nixpkgs.nixlore.dev>
In-Reply-To: <402342@nixpkgs.nixlore.dev>
References: <402342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402342#issuecomment-2833606279
X-GitHub-Login: hackrdotsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(for reference, this is what I mean when I say it occupies the terminal window with a cursor process)

![Image](https://github.com/user-attachments/assets/3cd616cd-b90c-48e0-98c6-2eb164a07bdf)

(none of these are actually critical errors, cursor itself runs mostly fine on my system but I don't like the fact that the `cursor` command isn't the same across systems partially breaking my workflow - and it seems like that's the case entirely because the "Install cursor to path" commands used to create a bash script and called it `cursor` (or optionally `code`) whereas on NixOS, we're just linking the cursor binary itself)

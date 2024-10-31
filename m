From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Linux Mint's Sticky app doesn't re-open after not showing the notes
Date: Thu, 31 Oct 2024 23:45:30 +0000
Message-ID: <352696.c2451028755@nixpkgs.nixlore.dev>
In-Reply-To: <352696@nixpkgs.nixlore.dev>
References: <352696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352696#issuecomment-2451028755
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> no errors shown

I don't think it will print anything if it is already running (e.g. check `pgrep -fa sticky`)? To actually get some logs, you will likely need to kill the existing one first I think. And to open the already running sticky I think you will have to open it from the tray (right click on it there is a `Manage Notes` item).

https://github.com/user-attachments/assets/5e368d3a-21a8-4400-9c5d-f4b2ae8fb196

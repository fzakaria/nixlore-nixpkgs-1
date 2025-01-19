From: "pelikanade" <pelikanade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: code-cursor: missing task bar icon on plasma wayland
Date: Sun, 19 Jan 2025 08:43:38 +0000
Message-ID: <357504.c2600761047@nixpkgs.nixlore.dev>
In-Reply-To: <357504@nixpkgs.nixlore.dev>
References: <357504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357504#issuecomment-2600761047
X-GitHub-Login: pelikanade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cursor app identifies itself with a wmclass of "cursor-url-handler", while VSCode does this right and identifies itself as "code".

![Image](https://github.com/user-attachments/assets/d29941aa-af61-481d-92b2-845bb9787f43)

![Image](https://github.com/user-attachments/assets/5f4cbc83-07fc-4f7c-b5cb-3bce2269453f)

This also happened with VSCode around Oct/Nov, 2024, see: https://github.com/microsoft/vscode/issues/154693

Looks like the Cursor team haven't pulled in the [patch](https://github.com/microsoft/vscode/pull/231472) yet.

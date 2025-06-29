From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] networkmanager: drop hard dependency on openconnect and cleanup plugin handling
Date: Sun, 29 Jun 2025 20:54:11 +0000
Message-ID: <421042.c3017105048@nixpkgs.nixlore.dev>
In-Reply-To: <421042@nixpkgs.nixlore.dev>
References: <421042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421042#issuecomment-3017105048
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The error for connections that will break as a result of this seems good (naming the plug‐in explicitly).

With `nm-connection-editor` I get

![image](https://github.com/user-attachments/assets/696fbd48-8938-438d-8c41-e79e899a3e4a)

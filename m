From: "jadewilk" <jadewilk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chip-ota-provider-app: init at 2024.7.2
Date: Sun, 17 May 2026 00:43:39 +0000
Message-ID: <377902.c4468672247@nixpkgs.nixlore.dev>
In-Reply-To: <377902@nixpkgs.nixlore.dev>
References: <377902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377902#issuecomment-4468672247
X-GitHub-Login: jadewilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

package seems fine but python-matter-server is abandoned and has not been updated to fix a bug with sending the update file
https://github.com/user-attachments/assets/22bbc8c5-6950-4c48-bf2f-f76172c454a0

best bet is to get the server component from https://github.com/matter-js/matterjs-server packaged and replace the package used by `services.matter-server.package`

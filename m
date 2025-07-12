From: "Tibso" <Tibso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] amulet-map-editor: init at 0.10.44
Date: Sat, 12 Jul 2025 14:09:11 +0000
Message-ID: <405548.c3065555637@nixpkgs.nixlore.dev>
In-Reply-To: <405548@nixpkgs.nixlore.dev>
References: <405548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405548#issuecomment-3065555637
X-GitHub-Login: Tibso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay I updated the editor and the modules and changed the metadatas to use `lib.licenses.unfree` whenever the Amulet license was not present in their respective repository.

I retested the editor and it still works with the UI issues already mentioned before. There are also random Pango segfaults that I forgot to mention before. But its apparently another issue that users experience (https://github.com/Amulet-Team/Amulet-Map-Editor/issues/1012).

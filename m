From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stdenv.mkDerivation: warn when overriding version without also overriding src
Date: Thu, 15 May 2025 02:54:20 +0000
Message-ID: <406535.r2841999129@nixpkgs.nixlore.dev>
In-Reply-To: <406535@nixpkgs.nixlore.dev>
References: <406535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406535#pullrequestreview-2841999129
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I double checked the inlining of the `extends` logic, and that looks fine. Just some little things to note.

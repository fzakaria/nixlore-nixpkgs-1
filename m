From: "Fif0uxx" <Fif0uxx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: calibre-web: kobo support broken
Date: Tue, 07 Apr 2026 15:52:30 +0000
Message-ID: <405974.c4200365918@nixpkgs.nixlore.dev>
In-Reply-To: <405974@nixpkgs.nixlore.dev>
References: <405974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405974#issuecomment-4200365918
X-GitHub-Login: Fif0uxx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi everyone. Just checking in on this as we are now in 2026 and Kobo support is still broken by default in nixpkgs. I've tested the latest unstable branch and it still fails with No module named 'jsonschema'.

Many users (including myself) are still forced to use manual overridePythonAttrs hacks to get basic Kobo sync working. Is there a plan to finally include these optional dependencies or at least provide a toggle in the NixOS module?

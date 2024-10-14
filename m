From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-webui: add passthru.updateScript
Date: Mon, 14 Oct 2024 09:55:21 +0000
Message-ID: <348459.c2410654897@nixpkgs.nixlore.dev>
In-Reply-To: <348459@nixpkgs.nixlore.dev>
References: <348459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348459#issuecomment-2410654897
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

I don't think adding an update script is needed.

The script only updates the hashes, but it doesn't check if Python dependencies were added or removed. This still needs manual work.

While having an automated process is great, it becomes pointless if it can't do the job correctly.

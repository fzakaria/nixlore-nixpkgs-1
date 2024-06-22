From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: bambu-studio, orca-sclicer: update
Date: Sat, 22 Jun 2024 16:01:08 +0000
Message-ID: <321685.c2184082568@nixpkgs.nixlore.dev>
In-Reply-To: <321685@nixpkgs.nixlore.dev>
References: <321685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321685#issuecomment-2184082568
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like bambustudio includes the libslic3r sources themselves. They still have an open PR https://github.com/bambulab/BambuStudio/pull/4172 that also seem related, maybe try pulling it in as a patch

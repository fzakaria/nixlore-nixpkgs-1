From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcachefs-tools: 1.7.0-unstable-2024-05-09 -> 1.9.2
Date: Tue, 09 Jul 2024 11:48:13 +0000
Message-ID: <321055.c2217437005@nixpkgs.nixlore.dev>
In-Reply-To: <321055@nixpkgs.nixlore.dev>
References: <321055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321055#issuecomment-2217437005
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue was with `bcachefs` kernel module, and has been fixed in 6.9.7+ releases. 

and Ofborg suggests the installer tests are [succeeding](https://github.com/NixOS/nixpkgs/pull/321055/checks?check_run_id=27135189079) as well. As such I have no reason to hold this further.

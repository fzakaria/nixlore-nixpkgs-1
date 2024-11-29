From: "ophestra" <ophestra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openh264: fix hash mismatch
Date: Fri, 29 Nov 2024 20:02:12 +0000
Message-ID: <360208.c2508543982@nixpkgs.nixlore.dev>
In-Reply-To: <360208@nixpkgs.nixlore.dev>
References: <360208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360208#issuecomment-2508543982
X-GitHub-Login: ophestra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think this might be a case of #257446, as the hashes in the patch are 8 characters long (instead of the usual 7). @ophestra could you add `?full_index=1` and regenerate the hash to avoid this in the future?

Done.

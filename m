From: "detroyejr" <detroyejr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] positron-bin: init at 2024.11.0-116
Date: Fri, 04 Oct 2024 15:19:31 +0000
Message-ID: <345140.c2393945943@nixpkgs.nixlore.dev>
In-Reply-To: <345140@nixpkgs.nixlore.dev>
References: <345140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345140#issuecomment-2393945943
X-GitHub-Login: detroyejr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on MacOS VM and it seems to work well. Both R and positron should pull from the same path for BLAS when printing `sessionInfo()`.

The author of radian wrote an [incredibly helpful comment](https://github.com/randy3k/radian/issues/491#issuecomment-2364788379) with an excellent summary of what the problem might be and how to fix it using `DYLD_INSERT_LIBRARIES`.

![20241004_07h17m44s_grim](https://github.com/user-attachments/assets/13dac9ca-5e2d-401f-b841-a01b4831154f)

If you all are still seeing something different, let me know.

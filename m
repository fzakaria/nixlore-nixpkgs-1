From: "Steffen70" <Steffen70@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Issue: dart run build_runner Cannot Find Flutter SDK in Nixpkgs
Date: Tue, 29 Oct 2024 08:13:52 +0000
Message-ID: <350726.c2443525977@nixpkgs.nixlore.dev>
In-Reply-To: <350726@nixpkgs.nixlore.dev>
References: <350726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350726#issuecomment-2443525977
X-GitHub-Login: Steffen70
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

![image](https://github.com/user-attachments/assets/92fc24d2-d167-4cba-be22-52bd71a316dd)

I’m getting the original error again: `Because spmobile depends on flutter_test from sdk which doesn't exist (the Flutter SDK is not available), version solving failed.` This is the same error as when I don’t set `FLUTTER_ROOT` at all. It looks like I need to set `FLUTTER_ROOT` to the main Flutter directory (not `bin`) for `dart run` to work.

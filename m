From: "TheRedScreen64" <TheRedScreen64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Restic_service_doesn=E2=80=99t_use_security_wrapper_binary?=
Date: Sun, 15 Sep 2024 20:25:19 +0000
Message-ID: <341999.c2351780891@nixpkgs.nixlore.dev>
In-Reply-To: <341999@nixpkgs.nixlore.dev>
References: <341999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341999#issuecomment-2351780891
X-GitHub-Login: TheRedScreen64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your response!
I really appreciate you taking the time, especially since you’re not the maintainer.
I see your point about running the service as root. However, my motivation for using a security wrapper was to avoid running the restic service as root while still maintaining full file access. I thought that this could reduce security risks. But it could well be that I’m overthinking this and the security risks are marginal. In that case, it's probably easier to just run it as root. 
In general, one would have to weigh whether it is more complicated to implement this than it is insecure to run as root.

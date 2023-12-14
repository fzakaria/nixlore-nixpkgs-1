From: "tirimia" <tirimia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] aws-gate: init at 0.11.3
Date: Thu, 14 Dec 2023 20:28:34 +0000
Message-ID: <273562.rc1427237467@nixpkgs.nixlore.dev>
In-Reply-To: <273562.rc1427224452@nixpkgs.nixlore.dev>
References: <273562@nixpkgs.nixlore.dev> <273562.rc1427224452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273562#discussion_r1427237467
X-GitHub-Login: tirimia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/aws-gate/disable-bootstrap.patch b/pkgs/by-name/aw/aws-gate/disable-bootstrap.patch
> @@ -0,0 +1,316 @@
> +diff --git a/aws_gate/bootstrap.py b/aws_gate/bootstrap.py
> +deleted file mode 100644
> +index 89e7516..0000000
> +--- a/aws_gate/bootstrap.py
> ++++ /dev/null

That would indeed have been very unpleasant. Fixed!

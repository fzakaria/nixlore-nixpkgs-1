From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unknown Display 31" detected in latest kernel+wayland+nvidia
Date: Sun, 07 Apr 2024 17:44:39 +0000
Message-ID: <302059.c2041542320@nixpkgs.nixlore.dev>
In-Reply-To: <302059@nixpkgs.nixlore.dev>
References: <302059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302059#issuecomment-2041542320
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# `rpmfusion` patches

The `simpledrm` patches were introduced in this commit https://github.com/rpmfusion/nvidia-kmod/commit/e25ab844f79ee70ff728dd45d12415c5d08ec1e6 and went away in this commit https://github.com/rpmfusion/nvidia-kmod/commit/6fb7291de11fde50a63480095992fd6a9c68af8f.

I don't see any reasoning or rationale for either their addition or their removal. Unfortunate!

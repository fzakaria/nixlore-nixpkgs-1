From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pixelorama: 0.11.4 -> 1.0.1
Date: Tue, 06 Aug 2024 19:51:18 +0000
Message-ID: <330914.c2272031966@nixpkgs.nixlore.dev>
In-Reply-To: <330914@nixpkgs.nixlore.dev>
References: <330914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330914#issuecomment-2272031966
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still doesn't work, but the previous issue is resolved and now it "just" complains about OpenGL 3.3.
![image](https://github.com/user-attachments/assets/56e771f8-5cf8-4236-b08d-85b64e270fde)

When I invoke it with `--rendering-driver vulkan` it also fails:
![image](https://github.com/user-attachments/assets/178f8a93-90f2-4a6b-8ed7-531d95c9ded9)

I already tried adding `libGL`, `libGLX`, `mesa`, `vulkan-header` & `vulkan-loader` to `buildInputs` without any improvement. Not sure what else to try.

From: "d-brasher" <d-brasher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comfyui: init at unstable-2025-04-26
Date: Mon, 28 Apr 2025 07:26:50 +0000
Message-ID: <402112.c2834229644@nixpkgs.nixlore.dev>
In-Reply-To: <402112@nixpkgs.nixlore.dev>
References: <402112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402112#issuecomment-2834229644
X-GitHub-Login: d-brasher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Problem 1** is probably due to [this](https://github.com/Comfy-Org/ComfyUI_frontend/blob/40034e77f9880cd210d3242b8c159112f47be34b/comfyui_frontend_package/setup.py#L6), requiring the `COMFYUI_FRONTEND_VERSION` env variable to be set, as they are doing in their [build pipeline](https://github.com/Comfy-Org/ComfyUI_frontend/blob/40034e77f9880cd210d3242b8c159112f47be34b/.github/workflows/release.yaml#L94).

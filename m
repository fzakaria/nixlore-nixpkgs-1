From: "alexanderkjeldaas" <alexanderkjeldaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_aider-chat_0.71_=E2=86=92_0.72.1?=
Date: Tue, 21 Jan 2025 12:13:40 +0000
Message-ID: <375515.c2604562475@nixpkgs.nixlore.dev>
In-Reply-To: <375515@nixpkgs.nixlore.dev>
References: <375515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375515#issuecomment-2604562475
X-GitHub-Login: alexanderkjeldaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This release adds support for deepseek r1 which is the SOTA model for price / performance as of yesterday.  Thus this upgrade is important.

Aider v0.72.1

    Fix model metadata for openrouter/deepseek/deepseek-r1

Aider v0.72.0

    Support for DeepSeek R1.
        Use shortcut: --model r1
        Also via OpenRouter: --model openrouter/deepseek/deepseek-r1
    Added Kotlin syntax support to repo map, by Paul Walker.
    Added --line-endings for file writing, by Titusz Pan.
    Added examples_as_sys_msg=True for GPT-4o models, improves benchmark scores.
    Bumped all dependencies, to pick up litellm support for o1 system messages.
    Bugfix for turn taking when reflecting lint/test errors.
    Aider wrote 52% of the code in this release.

Aider v0.71.1

    Fix permissions issue in Docker images.
    Added read-only file announcements.
    Bugfix: ASCII fallback for unicode errors.
    Bugfix: integer indices for list slicing in repomap calculations.

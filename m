From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] korrect: init at 0.1.3
Date: Sun, 01 Jun 2025 15:05:40 +0000
Message-ID: <403417.c2927387659@nixpkgs.nixlore.dev>
In-Reply-To: <403417@nixpkgs.nixlore.dev>
References: <403417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403417#issuecomment-2927387659
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dwt it appears that your commit in this PR was made with a bogus author setting in git, at least that's what I see in my `git-log` output. I don't want to be nitpicking here, but could you please double check that the setting is correct for you?
For example, your commit fails to render properly in the `tig` graph overview, which kinda makes me suspicious :eyes: 

Here's a screenshot:

![image](https://github.com/user-attachments/assets/37a83a57-2f6f-4a8e-94fd-c5e08cad6e04)

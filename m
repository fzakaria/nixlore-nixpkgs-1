From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] workflows/labels: manage approval labels
Date: Fri, 13 Jun 2025 15:33:35 +0000
Message-ID: <415259.c2970764322@nixpkgs.nixlore.dev>
In-Reply-To: <415259@nixpkgs.nixlore.dev>
References: <415259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415259#issuecomment-2970764322
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, the workflow_run stuff doesn't seem to be that reliable:

![2025-06-13T17:32:39,266835429+02:00](https://github.com/user-attachments/assets/6bf2e049-9921-40bf-97c6-894bb74450b2)

It should have added the label after the approval already, but only did after the force push.

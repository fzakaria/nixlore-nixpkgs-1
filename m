From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectl-rolesum: init at 1.5.6
Date: Fri, 31 Oct 2025 14:21:45 +0000
Message-ID: <409710.r3404275968@nixpkgs.nixlore.dev>
In-Reply-To: <409710@nixpkgs.nixlore.dev>
References: <409710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409710#pullrequestreview-3404275968
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixpkgs-review pr 409710 --eval local` runs on GitHub actions. (Except `aarch64-darwin`. It might be a temporal trouble in GitHub.)
```console
> ./bin/kubectl-rolesum --version
 > rolesum version 1.5.6

> ./bin/kubectl-rolesum --help
Summarize RBAC roles for the specified subject

Usage:
  kubectl rolesum [options] <SubjectName>

Examples:
  # Summarize roles bound to the "ci-bot" ServiceAccount.
  kubectl rolesum ci-bot

  # Summarize roles bound to the "developer" Group.
  kubectl rolesum -k Group developer

SubjectKinds:
  - ServiceAccount (default)
  - User
  - Group

Options:
  -h, --help                   Display this help message
  -n, --namespace string       Change the namespace scope for this CLI request
  -k, --subject-kind string    Set SubjectKind to summarize (default: ServiceAccount)
  -o, --options                List of all options for this command
  -c, --cluster-only           Ingore namespaced Roles and show only ClusterRoles
      --version                Show version for this command

Use "kubectl rolesum --options" for a list of all options (applies to this command).
```
